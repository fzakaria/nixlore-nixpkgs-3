From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Tue, 03 Mar 2020 22:44:43 +0000
Message-ID: <80609.c594210132@nixpkgs.nixlore.dev>
In-Reply-To: <80609@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#issuecomment-594210132
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No binaries in `/var/opt/mssql`, it is storing config though. Trying to be very specific, only packaged simple things before. I will take a stab at using `NIX_REDIRECTS` to move where `mssql-server` is storing that data again; the environment variables they expose only allow you to move database files, not the system configuration.
