From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 10 Sep 2018 04:39:28 +0000
Message-ID: <38624.c419785212@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-419785212
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I guess I should have read the manual before commenting, because it appears that exactly that is possible:

```
     -D, --detached filename
             When signing, designates that a detached signature should be written to the specified file. The code being
             signed is not modified and need not be writable.  When verifying, designates a file containing a detached sig-
             nature to be used for verification. Any embedded signature in the code is ignored.

     --detached-database
             When signing, specifies that a detached signature should be generated as with the --detached option, but that
             the resulting signature should be written into a system database, from where it is made automatically available
             whenever apparently unsigned code is validated on the system.
             Writing to this system database requires elevated process privileges that are not available to ordinary users.
```
