From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AccountService reports incorrect info
Date: Thu, 08 Oct 2020 17:13:41 +0000
Message-ID: <84634.c705708247@nixpkgs.nixlore.dev>
In-Reply-To: <84634@nixpkgs.nixlore.dev>
References: <84634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84634#issuecomment-705708247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the AccountsService bug is consistently not occurring in GNOME Shell process. It correctly detects that `systemAccount === false` and `localAccount === true`, thus hiding the menu item.

There is another independent bug that makes the menu item visible even when it should not be, as we noticed in https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602147213.

![Screenshot from 2020-10-08 19-44-45](https://user-images.githubusercontent.com/705123/95494833-d18b9280-099e-11eb-9c3e-fe71a6076fb8.png)

Triggering the `_updateLogout()` method manually correctly hides it.
