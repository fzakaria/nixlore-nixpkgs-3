From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: more options
Date: Wed, 13 Feb 2019 14:43:59 +0000
Message-ID: <55706.c463224896@nixpkgs.nixlore.dev>
In-Reply-To: <55706@nixpkgs.nixlore.dev>
References: <55706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55706#issuecomment-463224896
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see that @Ma27 worked too on the module. How can I merge our work without break the master ? :)

You should go back to your first commit (4c4f068c1496ba50d516402aca27486fde43dd2c) and then run something like `git rebase master`.

I didn't go through the changes (yet) so I don't know if there will be any conflicts. If you need assistance with resolving those, feelf ree to ping me.

> PS : I'm searching how to use a passwordFile option also and don't stock password on store.

You could read it with [`file_get_contents`](https://secure.php.net/manual/en/function.file-get-contents.php):
```nix
{
  environment.etc."roundcube/config.inc.php".text = ''
    <?php
    $config['smtp_pass'] = file_get_contents('${cfg.smtpPasswordFile}');
  '';
}
```
Please keep in mind that `file_get_contents` returns false and only yields a warning and this needs some better error handling.
