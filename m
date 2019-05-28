From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS tests waitForUnit does not handle oneshots
Date: Tue, 28 May 2019 13:20:40 +0000
Message-ID: <62155.c496513397@nixpkgs.nixlore.dev>
In-Reply-To: <62155@nixpkgs.nixlore.dev>
References: <62155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62155#issuecomment-496513397
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because oneshots go from `inactive -> activating -> inactive` and never reach the `active` state unless `RemainAfterExit=true`


It is hard to capture the `activating -> inactive` transition by just polling the CLI. A more healthy
solution would be to use the DBus API to listen to the appropriate unit events such that we can very clearly capture changes in unit states. But that would mean a substantial rewrite of our testing infrastructure. Maybe someone knows something simpler
