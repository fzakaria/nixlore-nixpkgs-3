From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-node-exporter.service does not start
Date: Mon, 17 Jun 2019 22:38:38 +0000
Message-ID: <63383.c502876869@nixpkgs.nixlore.dev>
In-Reply-To: <63383@nixpkgs.nixlore.dev>
References: <63383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63383#issuecomment-502876869
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>
I'll send a PR for this; the default group is wrong, and perhaps `exporters/node` should use DynamicUser anyway if it works.
```patch
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 20e7eba4341..144a20b2713 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -89,7 +89,7 @@ let
     };
     group = mkOption {
       type = types.str;
-      default = "nobody";
+      default = "nogroup";
       description = ''
         Group under which the ${name} exporter shall be run.
         Has no effect when <option>systemd.services.prometheus-${name}-exporter.serviceConfig.DynamicUser</option> is true.
```
</s>

Nope; `Jun 17 22:45:15 HOST node_exporter[2869]: node_exporter: error: unexpected Group=nogroup, try --help` with `default = "nogroup"`;
