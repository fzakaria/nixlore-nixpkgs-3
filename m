From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-1.0.5 doesn't work on OS X
Date: Fri, 04 Sep 2015 00:50:44 +0000
Message-ID: <9050.c137612881@nixpkgs.nixlore.dev>
In-Reply-To: <9050@nixpkgs.nixlore.dev>
References: <9050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9050#issuecomment-137612881
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this issue too. Weirdly, just running `mix` from different shells would give different errors (I use fish normally, so it's always an early suspect around problems like this). I would get an error like @jkakar got from `bash`, and an error like @gridaphobe from `fish`.

When I change my `~/.nix-profile/bin/mix` to this:

``` bash
#!/nix/store/dg8absgv0q0ri929wnzmbn64n5ni0ami-bash-4.3-p39/bin/bash -e
/nix/store/9yd1vqlyw5rdr0mj2xcbl08fllkx8dgg-elixir-1.0.5/bin/elixir -e "Mix.start; Mix.CLI.main"
```

Everything works, and in all shells the same way. Is this a valid fix?

(By "works", I mean I get `** (Mix) Could not find a Mix.Project, please ensure a mix.exs file is available`, but maybe that's a separate issue, or due to a lack of familiarity with Elixir/Erlang...)
