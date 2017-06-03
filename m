From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SOLR version is way out of date
Date: Sat, 03 Jun 2017 08:03:53 +0000
Message-ID: <24306.c305959555@nixpkgs.nixlore.dev>
In-Reply-To: <24306@nixpkgs.nixlore.dev>
References: <24306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24306#issuecomment-305959555
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc maintainers @rickynils @domenkozar 

For what it is worth, I have a nix expression for solr 6.5.1 [here](https://gist.github.com/ericsagnes/a28aab3c3f9ccdb80f4fe2158689464a), it is working ok if the required env vars are set correctly (`SOLR_LOGS_DIR`, `SOLR_PID_DIR`, `SOLR_HOME`, ...).

The problem being to upgrade the nixos module, as solr configuration is using many files and directories that make it nontrivial to abstract in a clean way.
