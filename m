From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Thu, 16 Feb 2017 01:26:19 +0000
Message-ID: <20726.c280199924@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-280199924
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked again, and the latest steam client still needs the `--no-engine` openssl to avoid crashing w/ mesa (https://github.com/NixOS/nixpkgs/pull/20269).  I'm not really sure how best to fix this, but there are at least a couple of options that come to mind:

* build mesa with libnettle instead of openssl
  I don't really like this solution because it's not actually a problem with mesa, and it could theoretically happen with any indirect dependency on openssl.

* force only the steam executable to load the `--no-engine` openssl?
  Could be tricky because the steam client self updates, and games inherit its environment.
