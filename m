From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Thu, 19 Mar 2020 15:32:23 +0000
Message-ID: <81284.c601245931@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-601245931
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `G_DBUS_DEBUG=call` I observed that it tries to call `org.freedesktop.Accounts.FindUserById()`
Looks like that request is made not by flatpak itself, but by libmalcontent
https://github.com/flatpak/flatpak/search?q=finduserbyid&unscoped_q=finduserbyid
https://github.com/endlessm/malcontent/search?q=finduserbyid&unscoped_q=finduserbyid
