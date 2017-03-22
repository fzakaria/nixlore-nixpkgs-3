From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser WebEngine backend has SSL errors on Google domains
Date: Wed, 22 Mar 2017 21:11:02 +0000
Message-ID: <23987.c288541015@nixpkgs.nixlore.dev>
In-Reply-To: <23987@nixpkgs.nixlore.dev>
References: <23987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23987#issuecomment-288541015
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out using NSS instead of BoringSSL fixes that. QtWebEngine uses it by default if it's available (so I needed only to provide it).
