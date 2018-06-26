From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 15:59:18 +0000
Message-ID: <42609.c400365512@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400365512
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's not good. You're not allowed to use Command Line Tools in Nixpkgs due to licensing issues. We unfortunately do not have a good sandbox available to enforce this. (/cc @copumpkin @lnl7)

Can someone mark this as broken until we can figure out a pure solution? Bazel should let us build without an Xcode SDK, which would be very much preferred. If not possible, we should try passing in ```xcbuild``` which has the fake SDK that I made.
