From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 14:16:36 +0000
Message-ID: <59179.r233033571@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#pullrequestreview-233033571
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks strange to mee – `start_native_transport` is `true` by default when not set in the config. So this can actually only be used to disable native transport. But in the docs you reference options which then aren't available in the module options, i.e. `rpc_port` and `native_transport_port`. I doubt that this is helpful. I'd suggest to either drop this commit or provide the additional options favoring the former.
