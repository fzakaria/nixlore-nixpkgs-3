From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Thu, 26 Mar 2020 21:25:57 +0000
Message-ID: <82422.c604695381@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-604695381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that would be nice to find out if it the issue was caused by flatpak update, or p11-kit update.

Apparently, Flatpak uses p11-kit to make the certificates from host available in the containers but it does not look like the code was touched in Flatpak 1.6 as far as I could tell. That would point to p11-kit issue but when I tried downgrading it for Flatpak using overlay, it did not seem to fix it – maybe some global service depends on it as well? What p11-kit version do you have on your system?
