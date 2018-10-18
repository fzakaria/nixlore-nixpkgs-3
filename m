From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:20:11 +0000
Message-ID: <48637.rc226484118@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226484118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard-plugs/security-privacy/hardcode-gsettings.patch b/pkgs/desktops/elementary/switchboard-plugs/security-privacy/hardcode-gsettings.patch
> @@ -0,0 +1,165 @@
> [...]
> +         load_disabled_rules ();
> +         foreach (var rule in disabled_rules.entries) {
> +             add_rule (rule.value, false, rule.key);
> +@@ -164,7 +167,7 @@ public class SecurityPrivacy.FirewallPanel : Granite.SimpleSettingsPage {
> +
> +     private void enable_rule (string hash) {
> +         UFWHelpers.add_rule (disabled_rules.get (hash));
> +-        delete_disabled_rule (hash);

Could you drop the whitespace change hunks? Possibly clean it up upstream.
