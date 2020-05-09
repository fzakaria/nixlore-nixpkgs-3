From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sat, 09 May 2020 16:45:04 +0000
Message-ID: <87094.c626203769@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626203769
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is definitely needed though is updating all references to old Python versions to newer Python versions.

Yeah I was just looking at all the references to `python35` and thinking that too!  Should we go to `python37` or `python38`?   

> Those two could be swapped but I don't really see the point of that.

Yeah I'd consider swapping them.  Not a huge deal, but at least for me, when I first started on NixOS, I had a lot of "how do I execute this single-file python script that has 2-3 dependencies?"  This question comes up naturally, because if you're hacking on a full-fledged project, it tends to be packaged up fully in Nix, but (at least to me a couple years ago) it was unclear how to do the simple stuff on NixOS.  

I'd order it like this:

1. Brief mention of `nix-shell -p 'python3.withPackages(p: with p; [ requests numpy ])'` for the really simple "poke the box, play with it and get a feel for how it works."

2. Then mention the `nix-shell` shebangs for single-scripts:

```nix
#!/usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ requests numpy ])"
```

3. Then mention how to create a persistent env in a file that you write and save.  

4. Then mention how to actually package up a new python module and build it as part of NixPkgs itself.

This feels like it has a more natural progression of: just getting your feet wet playing around -> something a little more complex and persistent but still relatively simple -> something even more complicated and persistent/robust -> fully contributing something to NixPkgs.  

I could take a look at sending a PR if you and @jonringer think that's a reasonable idea.  It's not actually adding new information, just a (potential) sequencing optimization.
