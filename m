From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Mon, 06 Jan 2020 21:23:25 +0000
Message-ID: <55531.c571320557@nixpkgs.nixlore.dev>
In-Reply-To: <55531@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#issuecomment-571320557
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ In your approach you bind `driver` attribute into your implementation of `cupswrapper` (see line 66), so one will not be able override the `cupswrapper` with a different `driver`. I don't know why you disagree with the current approach, but at least it provides a way override things using the `.override` provided by the `callPackage`.
