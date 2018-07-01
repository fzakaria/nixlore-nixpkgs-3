From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 21:59:27 +0000
Message-ID: <42748.c401636204@nixpkgs.nixlore.dev>
In-Reply-To: <42748@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#issuecomment-401636204
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module was not kept up to date with newer Neo4j package releases. The existing module's option declaration's stem from #19601, corresponding to Neo4j 3.0.6 (package is currently at 3.4.1). Furthermore, the existing module contains non-configurable settings that have been deprecated and since removed from most recent config setting docs, for example [dbms.connector.http.type](https://neo4j.com/docs/operations-manual/3.2/reference/configuration-settings/#config_dbms.connector.http.type). I am not sure how current versions of Neo4j handle deprecated settings this old in its configuration.

Putting work toward backward-compatibility at this point may not be worth much.
