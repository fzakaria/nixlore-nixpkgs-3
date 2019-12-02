From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restya-board: Restya board config fix
Date: Mon, 02 Dec 2019 04:24:57 +0000
Message-ID: <74763.r325011847@nixpkgs.nixlore.dev>
In-Reply-To: <74763@nixpkgs.nixlore.dev>
References: <74763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74763#pullrequestreview-325011847
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should leave the option name as `passwordFile` and correct the `sed` call only. No more `password` options which pollute the world readable nix store with secrets. Using `file_get_contents` will allow the program to access the `passwordFile` at runtime and keep the value secret+secure.

If you require any clarification on what I mean by this please do not hesitate to ask and I can provide more details.
