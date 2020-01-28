From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] correction on Guake i18n : guake use C locales (not gettext directly)
Date: Tue, 28 Jan 2020 23:09:28 +0000
Message-ID: <78488.c579515487@nixpkgs.nixlore.dev>
In-Reply-To: <78488@nixpkgs.nixlore.dev>
References: <78488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78488#issuecomment-579515487
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jtojnar ,

First of all, I'm a beginner on Nix ecosystem and I enjoyed trying and installing a lot of python packages on my Ubuntu distribution.

Most of them seem to be translate correctly to my native langue: french.

This is not the case with Guake.

The reason is that the most of them use "gettext" directly who's calling the native distribution locales.

Guake use the lib "locales" and return default values: en_us.UTF-8.

After searching on nixpkgs repo, I found and tried todoman who has the same architecture:
https://github.com/NixOS/nixpkgs/blob/66b7ad13c9c65fdd7610e564fcc82fe5eea8aaf6/pkgs/applications/office/todoman/default.nix#L28

It's possible that the good way is not to patch this package but configure linux distribution to integrate Nix.
If that is the case, it would probably be good to update installation script or complete documentation. (I did not find anything about it)

You absolutelty right for CHARSET: not necessary : I delete it.
