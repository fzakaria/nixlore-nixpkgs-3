From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jenkins-job-builder: fails to start
Date: Sun, 27 Dec 2026 12:57:04 +0000
Message-ID: <608036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608036
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11) and nixpkgs-unstable

### Describe the bug

It fails to run:
```
$ nix-build -A jenkins-job-builder && ./result/bin/jenkins-jobs 
/nix/store/m67i8n9r9mzf69bzjsc1mna624mq8nnj-python3.14-jenkins-job-builder-6.5.0
ERROR:stevedore.extension:Could not load 'delete': No module named 'pkg_resources'
ERROR:stevedore.extension:Could not load 'delete-all': No module named 'pkg_resources'
ERROR:stevedore.extension:Could not load 'get-plugins-info': No module named 'pkg_resources'
ERROR:stevedore.extension:Could not load 'list': No module named 'pkg_resources'
ERROR:stevedore.extension:Could not load 'test': No module named 'pkg_resources'
ERROR:stevedore.extension:Could not load 'update': No module named 'pkg_resources'
Traceback (most recent call last):
  File "/nix/store/m67i8n9r9mzf69bzjsc1mna624mq8nnj-python3.14-jenkins-job-builder-6.5.0/bin/.jenkins-jobs-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/m67i8n9r9mzf69bzjsc1mna624mq8nnj-python3.14-jenkins-job-builder-6.5.0/lib/python3.14/site-packages/jenkins_jobs/cli/entry.py", line 177, in main
    jjb = JenkinsJobs(argv)
  File "/nix/store/m67i8n9r9mzf69bzjsc1mna624mq8nnj-python3.14-jenkins-job-builder-6.5.0/lib/python3.14/site-packages/jenkins_jobs/cli/entry.py", line 60, in __init__
    self.parser = create_parser()
                  ~~~~~~~~~~~~~^^
  File "/nix/store/m67i8n9r9mzf69bzjsc1mna624mq8nnj-python3.14-jenkins-job-builder-6.5.0/lib/python3.14/site-packages/jenkins_jobs/cli/parser.py", line 112, in create_parser
    extension_manager.map(parse_subcommand_args, subparser)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2jky1azih93560diaiiqr1znrbf9lxyc-python3.14-stevedore-5.9.1/lib/python3.14/site-packages/stevedore/extension.py", line 377, in map
    raise NoMatches(f'No {self.namespace} extensions found')
stevedore.exception.NoMatches: No jjb.cli.subcommands extensions found
```
### Steps to reproduce

See above.

### Minimal reproducer
```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/6d1e08552d358616636956532f39ce68b7eb60a2.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.jenkins-job-builder' && ./result/bin/jenkins-jobs
```
### Expected behaviour

It runs, like it did before.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.git.a70507a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/xz2fsqqzw0dqwjibi4304q8yrb6wdd9h-nixpkgs-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608036
