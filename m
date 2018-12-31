From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 31 Dec 2018 09:27:34 +0000
Message-ID: <52767.c450624521@nixpkgs.nixlore.dev>
In-Reply-To: <52767@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#issuecomment-450624521
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler yes it was very much not my intention to break the API, sorry about that. I think I figured out the issue from your trace and it should be fixed in #53113. The issue was in `requiredPlugins`, which is only used by neovim while I only tested with vim. I've also added another testcase for the future.
