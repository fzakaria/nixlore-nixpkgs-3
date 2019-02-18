From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Mon, 18 Feb 2019 08:14:37 +0000
Message-ID: <50891.c464629589@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-464629589
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * What does it mean when an attribute set has a `data` and a `SRV` key?

It is an error, nix will tell you with a clear message that only one record type is allowed and yes, this is an oddity. I use it to have proper named NixOS options.

> * Having to pass a function as config is in general discouraged as these aren't serializable. See also #44601 as well.

That is true in general and I am not proposing this format without proper thought. The reason I still chose functions was, that the data needs pre-computation (e.g. transformation of var-length strings to a list of fixed-length strings). This is a complexity level that cannot be easily hidden without hurting other properties badly.

> * The function is really just used as a way to get a library function in scope without having to import the library, which is weird

I'm sorry, but this is not the reason for it. This notation was the only way I found to feed nix an un-evaluated lambda function. If you look closely, you will notice that you are allowed to do the following:
```nix
{
  services.tinydns.records = [
    { SRV = f: f "_service.example.com" 1 1 23 "server.example.com"; }
    { SRV = f: f "_service.example.com" 1 1 23 "replacement-server.example.com" "" "future-timestamp"; }
  ];
}
```
With this construct, you can supply a variable amount of arguments to a lambda notation. I have not found another way to do this with nix.

Why all the effort? As I wrote in my initial PR, on a medium-sized DNS Server you have to maintain thousands of records. It is not these one or two records that might look weird in the beginning but screenfuls of it. Interspersing data with named arguments or supplying fake argument due to the lack of support for variable amount of arguments did not seem to cut it. Reducing line noise was a top priority.

> * The arguments of the function are hard to know what they are. In NixOS I especially like how all options have a proper name, this would eliminate that benefit.

I cannot follow your argument. When you look closely you see that the record type is distinguished by an attribute name on the left. This is, of course, implemented as a NixOS option and, thus, has proper documentation in the right place. Please have a look at the generated documentation to see if that fits together.

>   srv = service: priority: weight: port: target: {
>     type = "srv";
>     inherit service priority weight port target;
>   };

This would have the following drawbacks:
* Function documentation separate from NixOS module documentation
* No varargs to functions, i.e. a lot of fake args in the module.

> Namely, these functions should just capture the arguments, leaving the interpretation and encoding to tinydns. Therefore these functions should be compatible and usable by other dns servers as well. Like this, the user is still free to use full attribute names (which will also be in the docs).

This can also be done in the current PR by using the `data` record type.

Having said all this: This is not my first PR to this project and I am very open to changes. Maintaining DNS records is a very special task that only hits very few users (but hits them hard). And I am proposing this non-obvious module with good reason and a lot of thought. So, if this does not find consent, I will gladly change it, but I beg to not ask for changes lightly or to just streamline it with the rest of the NixOS modules.
