From: "tom-kuca" <tom-kuca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: service doesn't start when enableStartTLSAuto is set to false
Date: Tue, 28 Apr 2020 01:05:33 +0000
Message-ID: <86160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86160
X-GitHub-Login: tom-kuca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab service do not start with configuration  `services.gitlab.smtp.enableStartTLSAuto = false;`.

TLDR  `boolToString` should be used instead of `toString` when creating config file.

 There is an error message in the log:
```
Apr 28 02:33:29 titan rc0mzxlhr0qg595fkpk22g8mcpczk553-gitlab-pre-start[1009452]: SyntaxError: /nix/store/bzgjldlpl0lrw02b1jrhid8gz1f63356-gitlab-12.8.8/share/gitlab/config/initializers/smtp_settings.rb:12: syntax error, unexpected ','
Apr 28 02:33:29 titan rc0mzxlhr0qg595fkpk22g8mcpczk553-gitlab-pre-start[1009452]:     enable_starttls_auto: ,
Apr 28 02:33:29 titan rc0mzxlhr0qg595fkpk22g8mcpczk553-gitlab-pre-start[1009452]:                           ^
Apr 28 02:33:29 titan rc0mzxlhr0qg595fkpk22g8mcpczk553-gitlab-pre-start[1009452]: /nix/store/bzgjldlpl0lrw02b1jrhid8gz1f63356-gitlab-12.8.8/share/gitlab/config/initializers/smtp_settings.rb:13: syntax error, unexpected ',', expecting end
Apr 28 02:33:29 titan rc0mzxlhr0qg595fkpk22g8mcpczk553-gitlab-pre-start[1009452]: ...ssl/certs/ca-certificates.crt",
…
Apr 28 02:33:29 titan systemd[1]: gitlab.service: Control process exited, code=exited, status=1/FAILURE
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add `services.gitlab.smtp.enableStartTLSAuto = false;` to `configuration.nix`
2. Run `nix-switch`

**Expected behavior**
GitLab service should be running after switching to new configuration.

**Additional context**

The file `smtp_settings.rb` mentioned in the error:

```ruby
if Rails.env.production?
  Rails.application.config.action_mailer.delivery_method = :smtp

  ActionMailer::Base.delivery_method = :smtp
  ActionMailer::Base.smtp_settings = {
    address: "localhost",
    port: 25,
    
    
    domain: "localhost",
    
    enable_starttls_auto: ,
    ca_file: "/etc/ssl/certs/ca-certificates.crt",
    openssl_verify_mode: 'peer'
  }
end
```
Note the missing value for `enable_starttls_auto: ,`. The problem seems to be at https://github.com/NixOS/nixpkgs/blob/c496b1b102457d0d7403a200087e4d3b5de0280c/nixos/modules/services/misc/gitlab.nix#L183, `toString` generates empty string:
```nix
nix-repl> builtins.toString false                                   
""
```

**Notify maintainers**
@fpletz @globin @krav @talyz 


**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.03.git.e03eeffd616M (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-19.09.2393.60c4ddb97fd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: []
# a list of nixos modules affected by the problem
module:
- gitlab
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86160
