From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 10:47:15 +0000
Message-ID: <54083.r193556288@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#pullrequestreview-193556288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks fine to me. However, I am still not convinced that this is the way to go. In my opinion, purity is one of the main benefits of Nix and I would like to push it beyond practicality – for example I was recently contemplating a setup hook that would patch C source code replacing `g_settings_new` with `g_settings_schema_source_new_from_directory`+`g_settings_schema_source_new_from_directory`+`g_settings_new_full`.
