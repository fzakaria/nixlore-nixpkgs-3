From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 28 Oct 2019 14:44:29 +0000
Message-ID: <71684.rc339603201@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r339603201
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> [...]
> +                cmd = args['startCommand']
> +                self.name = re.search('run-(.+)-vm$', cmd).group(1)
> +            except:
> +                self.name = 'machine'
> +
> +        self.script = args.get('startCommand', self.create_startcommand(args))
> +
> +        tmp_dir = os.environ.get('TMPDIR', '/tmp')

can we use `tempfile.tempdir` here instead?
