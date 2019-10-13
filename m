From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QML2_IMPORT_PATH is not set by package qtquickcontrols2
Date: Sun, 13 Oct 2019 20:42:26 +0000
Message-ID: <28336.c541457767@nixpkgs.nixlore.dev>
In-Reply-To: <28336@nixpkgs.nixlore.dev>
References: <28336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28336#issuecomment-541457767
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`[ $nullglob = "off" ]` is exactly backwards. `off` can't possibly need to be quoted -- it's a constant. `"$nullglob"` should be quoted so it's correctly parsed as exactly one word, even if it somehow doesn't include one of the expected single-shell-word values.
