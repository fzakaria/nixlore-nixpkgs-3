From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup tahoe module
Date: Thu, 27 Apr 2017 17:40:03 +0000
Message-ID: <25271.c297786811@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271#issuecomment-297786811
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Using `&&` makes it orders of magnitude more likely that the directory exists before the tahoe commands try to access it. I.e. mkdir can fail.
