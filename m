From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sat, 13 Oct 2018 15:29:42 +0000
Message-ID: <48289.c429550863@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-429550863
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 absolutely. Currently:
- The default `cache_file` here being a relative path means it is placed in the working directory of the `dnscrypt-proxy` process.
- The service has `DynamicUser` enabled:
    - No `HOME` has been specified for the dynamic user, so it defaults to `/`
    - `DynamicUser` also implies `ProtectSystem=strict`, which means `/` (among other things) are mounted read-only for the process

So should just need to set `WorkingDirectory` somewhere appropriate... maybe something like:
```nix
{
  CacheDirectory = "dnscrypt";
  WorkingDirectory = "/var/cache/dnscrypt";
}
```
With `DynamicUser`, this should actually end up under `/var/cache/private/dnscrypt`.

------

Otherwise, looks OK. Personally I was taking the route of more manually constructing the configuration file from well-typed options, as I like the benefits that offers:
- Can provide errors or warnings about configuration issues at evaluation time rather than at run time.
- Potentially insulate against change in the underlying program's configuration file format / syntax / semantics.
- Makes both the module and the underlying daemon/service more-or-less self-documenting; you can often figure out how to use services with modules written this way wholey by reading `man configuration.nix`.

But it's also a lot more work to implement, and presents some cognitive overhead to people already familiar with configuring the service directly.

I will most likely get around to finishing a version of the module done that way, but at the current rate it won't be for a couple of months (too many irons in the fire -- and too many fires, for that matter). I'm definitely happy to have something working in nixpkgs before then :+1:.
