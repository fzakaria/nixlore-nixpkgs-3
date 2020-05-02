From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect rendering of services.picom.settings in configuration.nix man page
Date: Sat, 02 May 2020 16:46:39 +0000
Message-ID: <86402.c622981844@nixpkgs.nixlore.dev>
In-Reply-To: <86402@nixpkgs.nixlore.dev>
References: <86402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86402#issuecomment-622981844
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for opening an issue, I did notice this a while ago but I had forgotten about it.

The type is actually correct: these `settings` options are inherently complex because they map a subset of Nix to a configuration format (JSON, INI, etc.). When you unfold their type (which is what the manual shows) it can get really complicated or even infinite if the type is recursive. 
The problem is the readily solved manually adding a meaningful description instead of letting ~Gollum~ Nix generate one.

This brings us to the second issue: the "sss" come from the implementation of the `listOf` type description, which is something like this
```
listOf = type: {
  ...
  description = "list of ${type.description}s"
}
```
This works as inteded for the simple case of a "primitive" type like `listOf int`, which gives "a list of ints" but produces `list of list of list ofs intsss` when nested multiple times.
As you said, this could be addressed by moving away from the current natural language kind of description to something more structured, using brackets. I'm not so sure about this, though.

Currently I'm working on a cleanup of the picom module, when done the description would read

![picom.settings](https://user-images.githubusercontent.com/2817565/80870183-2109bc00-8ca5-11ea-969a-6e6ee2ecdcde.png)
