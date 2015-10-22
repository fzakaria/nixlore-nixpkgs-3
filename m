From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Thu, 22 Oct 2015 19:46:32 +0000
Message-ID: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to define (declarative) Jenkins jobs, using Jenkins Job
Builder (JJB) as backend.

Example:

```
  services.jenkins = {
    enable = true;
    jobBuilder = {
      enable = true;
      yamlJobs = ''
        - job:
            name: jenkins-job-test
            builders:
              - shell: echo 'Hello world!'
      '';
    };
  };
```

Jobs can be defined using YAML, JSON and Nix.

Note that it really is declarative configuration; if you remove a
previously defined job, the module will remove the jobdir under
$JENKINS_HOME.

Jobs managed through the Jenkins WebUI (or by other means) are not
touched by this module.

Changes v1 -> v2:
- add nixJobs
- let jsonJobs take a list of strings (allows merge)
- 4 space indent in shell code

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10551
base-commit: 70aff600ff3c718e205760afc79259f7dfbfb815
