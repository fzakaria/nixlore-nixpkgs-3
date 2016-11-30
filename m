From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oracle-instantclient does not export required env variables
Date: Wed, 30 Nov 2016 10:25:50 +0000
Message-ID: <20354.c263837589@nixpkgs.nixlore.dev>
In-Reply-To: <20354@nixpkgs.nixlore.dev>
References: <20354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20354#issuecomment-263837589
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

path to libclntsh.so needs to be in environment variable LD_LIBRARY_PATH on linux and PATH on windows

OCI_LIB_DIR & ORACLE_HOME are not relevant, and should not be set in oracle-instantclient package.  They are somehow used by node-gyp, but that is problem with that npm package, that it uses wrong locations.
