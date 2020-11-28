From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sat, 28 Nov 2020 09:03:25 +0000
Message-ID: <35464.c735156701@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-735156701
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid It looks like something deleted the socket file, but it's still open by the gpg-agent service.  I have no idea how.
What does `systemctl status gpg-agent` says? I would try to log out and in again to see if the file is recreated.

@cirno-999 To confirm, try running `lsof -Uap (pidof gpg-agent)` and `strace gpg-connect-agent /bye 2>&1 | grep S.gpg-agent` and post te output.
