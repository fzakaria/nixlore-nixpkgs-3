From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-receiver: fix wrapper, direct dl url, $PWD needs escaping
Date: Sat, 25 Mar 2017 16:17:36 +0000
Message-ID: <24320.c289221856@nixpkgs.nixlore.dev>
In-Reply-To: <24320@nixpkgs.nixlore.dev>
References: <24320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24320#issuecomment-289221856
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with $PWD is that it gets expanded before time and prints an unusable path in ```/tmp/``` . I guess the reason for including this was to help users with file:// URI schema limitations, but I don't think that is really necessary. I can replace it with ```\$PWD```, if you request, though.
