From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Tue, 25 Sep 2018 00:32:58 +0000
Message-ID: <47159.c424168747@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424168747
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I found the issue!

For some reasons, before nextcloud is installed, `occ` doesn't seem to parse the configuration file, so all values stayed at default, which is why installation failed with the error above.

It's possible to set these options manually, see https://docs.nextcloud.com/server/14/admin_manual/configuration_server/occ_command.html#command-line-installation-label .

I did a POC in my [nextcloud branch](https://github.com/flokli/nixpkgs/tree/nextcloud). I didn't test anything other than the vm test, especially the `passFile` bits and using another database needs some testing - could you have a look?
