From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Thu, 25 Jun 2020 07:40:42 +0000
Message-ID: <38632.c649319582@nixpkgs.nixlore.dev>
In-Reply-To: <38632@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#issuecomment-649319582
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so if I just manually force it to use the `bin/` version of every path it thinks it needs, it works!... mostly. I'm still not sure this is the right approach, but it's the only one I knew how to implement.

There are still a few libraries that aren't picked up. The main one seems to be `libstdc++-6.dll`. It is not even being looked for, so it seems like maybe a problem with the output from `objdump`. I remember seeing people talking about `libc` being treated differently than other libraries, and this causing problems. Is this that same issue?
