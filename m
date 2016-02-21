From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 10:55:38 +0000
Message-ID: <13134.c186797765@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186797765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe just adding `shared_mime_info` into your `systemPackages` should resolve the problem (many desktops also cause it to be included by default IIRC). There are hooks in system env generation to update the mime database.
