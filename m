From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus SNMP setup cannot be ported
Date: Tue, 20 Nov 2018 16:12:43 +0000
Message-ID: <50519.c440330411@nixpkgs.nixlore.dev>
In-Reply-To: <50519@nixpkgs.nixlore.dev>
References: <50519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50519#issuecomment-440330411
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir with that in mind, to avoid having the users explicitly set `source_labels = [];` for their `relabel_configs` we could add it as the default in the prometheus module:
```diff
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -318,6 +318,7 @@ let
     options = {
       source_labels = mkOption {
         type = types.listOf types.str;
+        default = [];
         description = ''
           The source labels select values from existing labels. Their content
           is concatenated using the configured separator and matched against
```
Not sure if we wan't to do this though.
