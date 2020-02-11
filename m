From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x2goclient: fails to find sftp binary
Date: Tue, 11 Feb 2020 09:20:08 +0000
Message-ID: <78907.c584540951@nixpkgs.nixlore.dev>
In-Reply-To: <78907@nixpkgs.nixlore.dev>
References: <78907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78907#issuecomment-584540951
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the binary only needs to be added to the search path like this: https://github.com/averelld/nixpkgs/commit/ac2b1e9915c3176879361fb5fbeab50b177fcce3 but since this feature apparently never worked, there might be more broken or maybe the recent https://bugs.x2go.org/cgi-bin/bugreport.cgi?bug=1417 actually changed something.

I will test this and make a proper PR later.

Until then, as a possible workaround should the above not work, I think it should only happen while folder-sharing / printer support is enabled (in the client session settings).
