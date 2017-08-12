From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer wrapper broken
Date: Sat, 12 Aug 2017 02:24:56 +0000
Message-ID: <28175.c321951747@nixpkgs.nixlore.dev>
In-Reply-To: <28175@nixpkgs.nixlore.dev>
References: <28175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28175#issuecomment-321951747
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar introduced the wrapper in commit Sun Apr 23 17:08:12 2017 +0300 5565728670 system-config-printer: 1.5.7 -> 1.5.9  [Nikolay Amiantov]

Debugging with @cleverca22 we came to the conclusion $program_PATH isn't set anywhere. I was able to successfully build (although I'm sure it's not in a working state) by removing line 46: `--prefix PATH "$program_PATH"`
