From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znc: add configure options
Date: Thu, 18 Oct 2018 21:44:16 +0000
Message-ID: <48683.c431174562@nixpkgs.nixlore.dev>
In-Reply-To: <48683@nixpkgs.nixlore.dev>
References: <48683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48683#issuecomment-431174562
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What motivated disabling IPv6? If the machine can't connect to any IPv6, maybe it makes sense to disable IPv6 in the networking stack instead of in individual programs?

If the option is really necessary (because of some ZNC defect?), I suggest `withIPv6 ? true` instead of `withOutIPv6 ? false`.
