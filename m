From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: fix broken package [19.09]
Date: Sun, 13 Oct 2019 21:53:25 +0000
Message-ID: <71078.c541463381@nixpkgs.nixlore.dev>
In-Reply-To: <71078@nixpkgs.nixlore.dev>
References: <71078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71078#issuecomment-541463381
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I made this change locally and verified Arcanist works as it did under 19.03:

```
   environment.systemPackages = with pkgs; [
-    arcanist
+    (arcanist.override { php = php72; })
```

Thanks for the fix!
