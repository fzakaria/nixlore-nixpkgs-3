From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-1.0.5 doesn't work on OS X
Date: Thu, 30 Jul 2015 18:04:36 +0000
Message-ID: <9050.c126420398@nixpkgs.nixlore.dev>
In-Reply-To: <9050@nixpkgs.nixlore.dev>
References: <9050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9050#issuecomment-126420398
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, I get (also Nix 1.9 and OS X 10.10.4)

```
$ mix
Failed to execute process '/Users/gridaphobe/.nix-profile/bin/mix'. Reason:
exec: Exec format error
The file '/Users/gridaphobe/.nix-profile/bin/mix' is marked as an executable but could not be run by the operating system.
```

It seems to be an issue with the shebang in `~/.nix-profile/bin/mix` as

```
$ elixir ~/.nix-profile/bin/mix
** (Mix) Could not find a Mix.Project, please ensure a mix.exs file is available
```

seems to work just fine.

I don't see anything obviously wrong with

```
$ cat ~/.nix-profile/bin/mix
#!/nix/store/3vl3kb4r8h6abzsl46gg1nhz7ip3s1x2-elixir-1.0.5/bin/elixir
# Reminder: apply any changes in this file to bin\mix.bat
Mix.start
Mix.CLI.main
```

though...

(PS hi @jkakar, long time no see :)
