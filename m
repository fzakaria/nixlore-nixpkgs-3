From: "trusktr" <trusktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations empty.
Date: Fri, 17 Jan 2020 23:43:31 +0000
Message-ID: <31351.c575836688@nixpkgs.nixlore.dev>
In-Reply-To: <31351@nixpkgs.nixlore.dev>
References: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351#issuecomment-575836688
X-GitHub-Login: trusktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS UX problem.

As a new user to NixOS, Googleing around for "nixos list generations" in order to see what generation I'm currently on leads to results like `nix-env --list-generations` which, as mentioned above, doesn't show system generations.

I'm a single user on my system, and using `nix-env` to manage packages doesn't seem like a good fit. I just want my system to have whatever I need, and prevent it from writing anything in my home folder.

I think the expectation that new NixOS users have is that `nix-env --list-generations` will simply list the system generations, not multi-user generations for the current user.

Maybe the command can be updated to show both, or someting, by default? As an example, the following would actually help new users get an idea of what's going on:

```
$ nix-env --list-generations
system:
   1   2020-01-06 19:08:56   
   2   2020-01-13 15:46:54   
   3   2020-01-13 16:34:14   
   4   2020-01-13 16:48:07   
   5   2020-01-13 21:19:21   
   6   2020-01-14 01:18:33   (current)

user:
   1   2020-01-07 18:32:25   
   2   2020-01-13 16:42:23   (current)
```

When people start using NixOS, they'll start with a `configuration.nix` file, and as a result it is intuitive to expect that `nix-env --list-generations` shows the system generations because those are what we start with.

I don't think it is likely that people using `nix` will start without NixOS (thus not care about the system generations), but I could be wrong.

All in all, as _awesome_ as the Nix system is, the CLIs are confusing to use from a UX perspective, especially for new people.
