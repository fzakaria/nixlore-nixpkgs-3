From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Thu, 21 Feb 2019 10:59:38 +0000
Message-ID: <55807.c465956586@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-465956586
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 :

> I believe instructions on how to mount specific drives and file systems do not necessarily need to be included in the manual, as mounting options are not a NixOS-specific thing. A short notice that device options can be set with `options` should do.

It needs to explain the syntax for including options, as well as explain that the fileSystems entries are being assembled into a list of arguments and passed directly into the `mount` command (this is not apparent, but it is necessary for users to know what to include as options). The syntax is not discoverable, because it is predicated on the decision of the language designers when they were choosing how the language should operate and how the specific command's pieces should be split into different variables. This is a problem: if `device="/blah"` is an argument and `options=["blah" "blah"]` is just more arguments, why aren't these just put into one giant `options=` statement? The distinction is arbitrary and contingent on the preferences of the language designer. Because of this idiosyncrasy in the Nix language syntax for the `mount` command, it is therefore *required* to explain the syntax in detail, in the mounting section in the manual.

@grahamc :

> P.S. Pretty sure Linux's default behavior can't be described as idiotic in this case. Please don't be rude in our issue tracker, it is unnecessary and unwanted.

The numeric umask system (as opposed to the symbolic one) is actually a 100% idiotic design that should have never made it past the "should I do this?" check. There is not a single solid advantage to forcing users to memorize a secret code system and then memorize an arbitrary number with special significance that they must then subtract the other memorized numbers from. If I wanted to memorize a cryptographic cipher, I would have joined the CIA. All I want to do is use my files. Whoever decided to make it numeric was thinking "gee I can save a few keystrokes and half a second when typing," and now they've confused everyone with this unnecessary, unintuitive, jargony "mask" concept.
https://www.computerhope.com/unix/uumask.htm would be a good source to cite.

- EDIT: I'm going to apologize here. I really forgot what the heck I said was idiotic, and it wasn't the umask system, initially. I changed my original post to remove the phrase "idiotic". However umask really deserves the hate instead of the default mount options. I'm going to argue that the Nix syntax rules should be changed so that the mounting statement does not even compile if it is missing the `uid` option (and maybe `gid`, if it is important).

### Symbolic representation feature idea

Assuming that the language has to format the options into arguments, how does one specify a symbolic option similar to the `-S` option for `umask`?
Example Nix options:
```
options=["-S" "uid=1000" ... "u+rwx,g+rwx,o+rwx" ]
```

Is the `options=` field generic (applicable to all command line calls?)

These are all problems for an experienced knowledgeable user. This can only be 100x more confusing for a new user. The manual is not prepared for the questions that will go through their minds.

@OPNA2608 :

> iirc if you have mounted a Windows 8 (and up) system partition, [it's likely that you still need to turn off Windows' Fast Boot and Hibernation behaviour.](https://www.linuxuprising.com/2019/01/fix-windows-10-or-8-partition-mounted.html)

Thanks for the heads up. I will include in the Manual, in future.

@grahamc :

> Hey @AMDphreak I'm glad @ivan could help you. Maybe you would like to send a PR improving our fine manual? w.r.t.

I hope to. I'm planning on fixing all of the recommendations/bugs I've reported after I get a working system and figure out what generator stack the manual is written in and where it is in the git repo.

> @ivan's example having `,`s I assume you found the solution to that based on the List example in the NixOS manual:

I found the solution somehow, probably a syntax error message.
