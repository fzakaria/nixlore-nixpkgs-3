From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redmine fails on NixOS 20.03pre
Date: Sun, 01 Mar 2020 15:56:08 +0000
Message-ID: <81444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81444
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When upgrading from NixOS 19.09 to NixOS 20.03pre my Redmine installation stops working.

**To Reproduce**
I use the following configuration for Redmine:
```
      services.redmine = {
        enable = true;
        database = {
          password = "XXXXXXXX"; # stored in the nix store!
          type = "postgresql";
          port = 5432;
        };
        # The comment in the following configuration is needed to get
        # indentation right!
        extraConfig = ''
        # Outgoing mail configuration
          email_delivery:
            delivery_method: :smtp
            smtp_settings:
              ssl: true
              enable_starttls_auto: true
              address: "sslout.df.eu"
              port: 465
              domain: "wertschuetz.com"
              user_name: "redmine@wertschuetz.com"
              password: "XXXXXXXX"
        '';
        themes = {
          purplemine2 = builtins.fetchurl {
            url = https://github.com/mrliptontea/PurpleMine2/archive/v2.8.0.zip;
            sha256 = "1kczlwy66wzf67vr67r9cda9msnwhwpkivxifkzjh2474wmcif13";
          };
        };
      };
```
State version is 19.09.

**Expected behavior**
I would expect that Redmine starts automatically, or if it is down I an start it with `systemctl start redmine.service`. Instead I get:
```
[root@redmine:~]# systemctl start redmine
Job for redmine.service failed because the control process exited with error code.
See "systemctl status redmine.service" and "journalctl -xe" for details.
```
In the log file I see:
```
Mar 01 15:43:23 redmine.wertschuetz.de systemd[1]: Starting redmine.service...
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]: /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bundler.rb:22: wa>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]: /nix/store/z8bkxg293nr0yfhvb8vibag4psqy95ia-bundler-1.17.3/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bundler.rb:22: warni>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]: /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bundler.rb:24: wa>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]: /nix/store/z8bkxg293nr0yfhvb8vibag4psqy95ia-bundler-1.17.3/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bundler.rb:24: warni>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]: /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bundler/feature_f>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/7m37y7bndwf1x3dw6bcjqp2skqmzcgnm-ruby-2.5.7/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:72:i>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/7m37y7bndwf1x3dw6bcjqp2skqmzcgnm-ruby-2.5.7/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:72:i>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/exe/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/lib/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/lix76l3dqki9rw3xd16i7bh9915hq68n-redmine-env-4.1.0/lib/ruby/gems/2.5.0/gems/bundler-1.17.3/exe/bund>
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/vsdw22c0qd47p13lbsibawqac6a81qs9-redmine-4.1.0/share/redmine/bin/bundle:4:in `load'
Mar 01 15:43:23 redmine.wertschuetz.de flxbsfgbxcwrfj3nv8xsh7mqmfpjh1xw-unit-script-redmine-pre-start[15407]:         from /nix/store/vsdw22c0qd47p13lbsibawqac6a81qs9-redmine-4.1.0/share/redmine/bin/bundle:4:in `<main>'
Mar 01 15:43:23 redmine.wertschuetz.de systemd[1]: redmine.service: Control process exited, code=exited, status=1/FAILURE
Mar 01 15:43:23 redmine.wertschuetz.de systemd[1]: redmine.service: Failed with result 'exit-code'.
Mar 01 15:43:23 redmine.wertschuetz.de systemd[1]: Failed to start redmine.service.
```
**Additional context**
The system is deployed using NixOps, but I expect this makes no difference.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.95, NixOS, 20.03beta358.4f8bc8e10bf (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- redmine
# a list of nixos modules affected by the problem
module:
- service.redmine
```
@aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81444
