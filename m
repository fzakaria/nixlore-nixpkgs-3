From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: init -> 0.5.0
Date: Mon, 25 Jun 2018 15:12:28 +0000
Message-ID: <42535.c399987028@nixpkgs.nixlore.dev>
In-Reply-To: <42535@nixpkgs.nixlore.dev>
References: <42535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42535#issuecomment-399987028
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty line removed as suggested. 

The reason to disable tests is that there is an interference with different versions of Qt installed in the build profile. This leads to an error:

_qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem._

Once installed, the application works exactly like it should.
