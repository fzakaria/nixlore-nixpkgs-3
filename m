From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-specific systemd patch makes tmpfiles.d unreliable
Date: Tue, 28 May 2019 02:13:09 +0000
Message-ID: <47550.c496339728@nixpkgs.nixlore.dev>
In-Reply-To: <47550@nixpkgs.nixlore.dev>
References: <47550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47550#issuecomment-496339728
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `_netdev` mount option sounds like a great fix to me! Does that require people to change their existing NixOps configurations, or is there a reasonable way to automatically set that flag?

If you specify that mount option, is the systemd upgrade even necessary? Even systemd 239 from NixOS 19.03 documents that mount option in `systemd.mount(5)`.
