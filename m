From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (48) An unknown option was passed in to libcurl
Date: Fri, 04 May 2018 13:56:40 +0000
Message-ID: <39949.c386609305@nixpkgs.nixlore.dev>
In-Reply-To: <39949@nixpkgs.nixlore.dev>
References: <39949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39949#issuecomment-386609305
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like curl/libcurl aren't the same version.

Ways to check if this is the case:

* `curl -V`
* `ldd curl`
* `LD_DEBUG=libs curl`

The next step will be determining why the wrong libcurl is being used.

My best guess is LD_LIBRARY_PATH is pointing it to the wrong one, check it's value.
