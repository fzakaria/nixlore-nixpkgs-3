From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Tue, 16 Feb 2016 18:17:34 +0000
Message-ID: <1083.c184808044@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-184808044
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, symlinks were not allowed because they are ought to be added by `systemctl enable/disable`, so they keep track of enabled units by checking if they are symlinks. But we don't use `enable/disable` at all on NixOS, so the should be file.

That being said, I don't know much about internals of systemd and judge only by this commit message, so these thoughts are very potentially wrong.
