From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leancrypto: fix status JSON and cert generator tests
Date: Tue, 15 Dec 2026 05:31:35 +0000
Message-ID: <602622.c7724720893@nixpkgs.nixlore.dev>
In-Reply-To: <602622@nixpkgs.nixlore.dev>
References: <602622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602622#issuecomment-7724720893
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't meant to fix the darwin failure, right?

It should. `leancrypto:Status JSON` was [skipped](https://github.com/smuellerDD/leancrypto/blob/4b320d5b9d21714852284d1b9455b63d550835a8/internal/tests/status_tester_json.sh#L26-L29) on linux and failed on darwin. It wasn't skipped on darwin where `/usr/bin/jq` is exposed to the sandbox.
