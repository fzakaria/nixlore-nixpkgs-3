From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: gitaly throws warnings at the user
Date: Thu, 06 Feb 2020 18:42:07 +0000
Message-ID: <79374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79374
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When pushing to my gitlab instance it throws warnings at the user

**To Reproduce**
Steps to reproduce the behavior:
1. Set up a gitlab instance
2. interact with gitaly (push, fetch)
3. see the warnings, hopefully

**Expected behavior**
No warnings should be shown

**Screenshots**

```
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: already initialized constant JSON::NaN
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:100: warning: previous definition of NaN was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: already initialized constant JSON::Infinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:102: warning: previous definition of Infinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: already initialized constant JSON::MinusInfinity
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:104: warning: previous definition of MinusInfinity was here
remote: /nix/store/j8j1nmr8k4lh03h5sh4zb8wf4skjcjs9-ruby2.6.5-json-2.2.0/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: already initialized constant JSON::UnparserError
remote: /nix/store/7za614zraf7jzby6zahz56qgs9kmchgs-gitaly-env/lib/ruby/gems/2.6.0/gems/json-2.2.0/lib/json/common.rb:129: warning: previous definition of UnparserError was here
```


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.0, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(mil): `""`
 - nixpkgs: `/var/src/nixpkgs`

(nixpkgs is at a21c2fa3ea2b88e698db6fc151d9c7259ae14d96)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gitaly
# a list of nixos modules affected by the problem
module: gitlab
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79374
