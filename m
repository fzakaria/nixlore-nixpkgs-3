From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: pick upstream fix for Darwin, move to pname
Date: Sat, 04 May 2019 02:00:34 +0000
Message-ID: <60849.c489284879@nixpkgs.nixlore.dev>
In-Reply-To: <60849@nixpkgs.nixlore.dev>
References: <60849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60849#issuecomment-489284879
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could maybe make the change only cause the rebuilds on Darwin, `= if !stdenv.hostPlatform.isDarwin then null else fetchpatch...` with a note to simplify on next rebuild?

If it is currently broken, for Darwin these aren't rebuilds.. just "builds" :)
