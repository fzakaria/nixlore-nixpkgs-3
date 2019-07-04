From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 04 Jul 2019 15:32:30 +0000
Message-ID: <61312.c508520477@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-508520477
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @spacefrogg, I updated the pull request and applied your requests (and responded to non-request comments).  Two further remarks are in order:

* IBM published a new TSM client about a week ago (8.1.8.0).  The pull request has been updated to use the latest version.
* The module has been split into a "program" module and a "service" module, as requested.  The "program" module creates the final, wrapped, tsm client package based on the module's configuration.  Since the "service" module needs the wrapped package to call the executable `dsmc`, the "program" module makes the wrapped package available via the new `wrappedPackage` option.
