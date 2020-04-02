From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build of desktop items
Date: Thu, 02 Apr 2020 11:05:54 +0000
Message-ID: <84095.c607778267@nixpkgs.nixlore.dev>
In-Reply-To: <84095@nixpkgs.nixlore.dev>
References: <84095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84095#issuecomment-607778267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper solution here would be to actually install the icons into the correct directory.
This is what fedora does:
* https://src.fedoraproject.org/rpms/calibre/blob/master/f/calibre.spec#_202
* https://src.fedoraproject.org/rpms/calibre/blob/master/f/calibre.spec#_224

This is the failing check for the icons:
* https://gitlab.freedesktop.org/xdg/desktop-file-utils/-/blob/master/src/validate.c#L1042

Glancing at the source, I don't think the exec key will be a problem for the validator.
