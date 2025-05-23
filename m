From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 23 May 2025 12:13:13 +0000
Message-ID: <66346.c2904226182@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-2904226182
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DaniD3v `separatedString " "` breaks passing of arguments with spaces, because `concatStringsSep " " [ "foo bar" ] == concatStringsSep " " [ "foo" "bar" ]`. It should be `listOf str` so that you can use `lib.escapeShellArgs` to turn it into a string that bash properly interprets :)
