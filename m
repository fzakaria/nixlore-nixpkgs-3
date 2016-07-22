From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 21:06:30 +0000
Message-ID: <16273.c234656756@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234656756
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I:
1. Enabled the server and agent locally.
2. Tried to add a project (nixpkgs.)
3. I couldn't test the connection because git wasn't installed, so:
4. I added git to the packages for both the server and the agent.
5. Successfully tested the connection.
6. Added a build job for nixpkgs to `nix-build ./doc`.
7. Enabled the agent in the Agents tab
8. Successfully built the docs!

This configuration XML was used:
``` xml
<?xml version="1.0" encoding="utf-8"?>
<cruise xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="cruise-config.xsd" schemaVersion="81">
  <server artifactsdir="artifacts" commandRepositoryLocation="default" serverId="1f2a281c-26d9-4ec1-92de-73f1f4230dce" />
  <pipelines group="defaultGroup">
    <pipeline name="nixpkgs">
      <materials>
        <git url="https://github.com/NixOS/nixpkgs.git" shallowClone="true" />
      </materials>
      <stage name="defaultStage">
        <jobs>
          <job name="defaultJob">
            <tasks>
              <exec command="nix-build">
                <arg>./doc</arg>
                <runif status="passed" />
              </exec>
            </tasks>
          </job>
        </jobs>
      </stage>
    </pipeline>
  </pipelines>
  <agents>
    <agent hostname="nixos" ipaddress="192.168.1.253" uuid="6d9f64b7-9d8d-4855-aede-b1e4ae4e244c" />
  </agents>
</cruise>
```
and the build output:
```
21:01:58.854 [go] Job Started: 2016-07-22 21:01:58 UTC

21:01:58.854 [go] Start to prepare nixpkgs/2/defaultStage/1/defaultJob on nixos [/var/lib/go-agent]
21:01:58.866 [go] Start to update materials.

21:01:58.867 [go] Start updating files at revision 649db354bf1ae7e7a5752564b7f2e9f5caf332a1 from https://github.com/NixOS/nixpkgs.git
21:01:58.975 [GIT] Fetching changes
21:02:54.164 STDERR: From https://github.com/NixOS/nixpkgs
21:02:54.165 STDERR:    575e0e2..649db35  master     -> origin/master
21:02:55.751 STDERR:  * [new tag]         0.1        -> 0.1
21:02:55.752 STDERR:  * [new tag]         0.13       -> 0.13
21:02:55.753 STDERR:  * [new tag]         0.14       -> 0.14
21:02:55.753 STDERR:  * [new tag]         0.2        -> 0.2
21:02:55.754 STDERR:  * [new tag]         0.3        -> 0.3
21:02:55.755 STDERR:  * [new tag]         0.4        -> 0.4
21:02:55.755 STDERR:  * [new tag]         15.09-beta -> 15.09-beta
21:02:55.756 STDERR:  * [new tag]         backups/cve-2010-3856@34170 -> backups/cve-2010-3856@34170
21:02:55.757 STDERR:  * [new tag]         backups/glib-2.30-take2@33502 -> backups/glib-2.30-take2@33502
21:02:55.757 STDERR:  * [new tag]         backups/kde-4.7@34170 -> backups/kde-4.7@34170
21:02:55.758 STDERR:  * [new tag]         backups/kernel-config@19023 -> backups/kernel-config@19023
21:02:55.759 STDERR:  * [new tag]         backups/libpng15@32782 -> backups/libpng15@32782
21:02:55.760 STDERR:  * [new tag]         backups/martin@828 -> backups/martin@828
21:02:55.760 STDERR:  * [new tag]         backups/master@10848 -> backups/master@10848
21:02:55.760 STDERR:  * [new tag]         backups/master@59 -> backups/master@59
21:02:55.760 STDERR:  * [new tag]         backups/modular-python@26697 -> backups/modular-python@26697
21:02:55.761 STDERR:  * [new tag]         backups/multiple-outputs-sandbox@34172 -> backups/multiple-outputs-sandbox@34172
21:02:55.761 STDERR:  * [new tag]         backups/multitask-builds@34175 -> backups/multitask-builds@34175
21:02:55.761 STDERR:  * [new tag]         backups/nixos-pkgs@34170 -> backups/nixos-pkgs@34170
21:02:55.762 STDERR:  * [new tag]         backups/pure-python@34174 -> backups/pure-python@34174
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates-merge@10849 -> backups/stdenv-updates-merge@10849
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates2@18273 -> backups/stdenv-updates2@18273
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates2@18282 -> backups/stdenv-updates2@18282
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates@15332 -> backups/stdenv-updates@15332
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates@19858 -> backups/stdenv-updates@19858
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates@32824 -> backups/stdenv-updates@32824
21:02:55.762 STDERR:  * [new tag]         backups/stdenv-updates@34093 -> backups/stdenv-updates@34093
21:02:55.762 STDERR:  * [new tag]         backups/udev-173@28837 -> backups/udev-173@28837
21:02:55.762 STDERR:  * [new tag]         backups/usability@34170 -> backups/usability@34170
21:02:55.762 STDERR:  * [new tag]         backups/x-updates@22736 -> backups/x-updates@22736
21:02:55.763 STDERR:  * [new tag]         backups/x-updates@26704 -> backups/x-updates@26704
21:02:55.763 STDERR:  * [new tag]         backups/xorg-7.5@18179 -> backups/xorg-7.5@18179
21:02:55.763 STDERR:  * [new tag]         binary     -> binary
21:02:55.763 STDERR:  * [new tag]         last-glibc-2.13 -> last-glibc-2.13
21:02:55.763 STDERR:  * [new tag]         release-16.03-start -> release-16.03-start
21:02:55.783 [GIT] Performing git gc
21:02:55.794 [GIT] Reset working directory pipelines/nixpkgs
21:02:55.795 [GIT] Cleaning all unversioned files in working copy
21:02:56.205 [GIT] Cleaning submodule configurations in .git/config
21:02:56.315 [GIT] Updating working copy to revision 649db354bf1ae7e7a5752564b7f2e9f5caf332a1
21:02:56.461 HEAD is now at 649db35 Merge pull request #17183 from mstone/darwin/fix-r-gettext-gfortran
21:02:56.562 [GIT] Removing modified files in submodules
21:02:56.751 [GIT] Cleaning all unversioned files in working copy
21:02:57.169 [go] Done.

21:02:57.170 [go] setting environment variable 'GO_SERVER_URL' to value 'https://127.0.0.1:8154/go/'
21:02:57.170 [go] setting environment variable 'GO_TRIGGER_USER' to value 'anonymous'
21:02:57.171 [go] setting environment variable 'GO_PIPELINE_NAME' to value 'nixpkgs'
21:02:57.171 [go] setting environment variable 'GO_PIPELINE_COUNTER' to value '2'
21:02:57.171 [go] setting environment variable 'GO_PIPELINE_LABEL' to value '2'
21:02:57.171 [go] setting environment variable 'GO_STAGE_NAME' to value 'defaultStage'
21:02:57.171 [go] setting environment variable 'GO_STAGE_COUNTER' to value '1'
21:02:57.171 [go] setting environment variable 'GO_JOB_NAME' to value 'defaultJob'
21:02:57.171 [go] setting environment variable 'GO_REVISION' to value '649db354bf1ae7e7a5752564b7f2e9f5caf332a1'
21:02:57.172 [go] setting environment variable 'GO_TO_REVISION' to value '649db354bf1ae7e7a5752564b7f2e9f5caf332a1'
21:02:57.172 [go] setting environment variable 'GO_FROM_REVISION' to value 'c1d24efd6a28372019b9c8cd110737b1739105dc'

21:02:57.190 [go] Start to build nixpkgs/2/defaultStage/1/defaultJob on nixos [/var/lib/go-agent]
21:02:57.190 [go] Current job status: passed.

21:02:57.190 [go] Start to execute task: <exec command="nix-build" >
<arg>./doc</arg>
</exec>.
21:02:58.789 these paths will be fetched (0.19 MiB download, 0.91 MiB unpacked):
21:02:58.789   /nix/store/qyz2qh5fqcxqml6ngax855kz8xzrn92p-nixpkgs-manual
21:02:58.790 fetching path ‘/nix/store/qyz2qh5fqcxqml6ngax855kz8xzrn92p-nixpkgs-manual’...
21:02:58.890 
21:02:58.891 *** Downloading ‘https://cache.nixos.org/nar/1pzq21rayl51vpzzipah1d1pjlfqf7n0xrxvv34bdpsjimxl8yk4.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qyz2qh5fqcxqml6ngax855kz8xzrn92p-nixpkgs-manual’...
21:02:58.903   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
21:02:58.904                                  Dload  Upload   Total   Spent    Left  Speed
21:02:58.905 
21:02:59.104   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
21:02:59.406   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
21:02:59.407 100  197k  100  197k    0     0   393k      0 --:--:-- --:--:-- --:--:--  393k
21:02:59.416 
21:02:59.902 /nix/store/qyz2qh5fqcxqml6ngax855kz8xzrn92p-nixpkgs-manual
21:03:00.031 [go] Current job status: passed.

21:03:00.044 [go] Start to create properties nixpkgs/2/defaultStage/1/defaultJob on nixos [/var/lib/go-agent]
21:03:00.044 [go] Start to upload nixpkgs/2/defaultStage/1/defaultJob on nixos [/var/lib/go-agent]
21:03:00.134 [go] Job completed nixpkgs/2/defaultStage/1/defaultJob on nixos [/var/lib/go-agent]
```
Regarding the tests: I think it is helpful to assert the server starts up, but I feel a bit less worried about the agent tests. That is a much more complicated test to implement, anyway.

I do think we should consider having git in the default path.

I'm about to merge it, but want to check a couple more things.

Nice work!

---

Review status: all files reviewed at latest revision, 2 unresolved discussions.

---

_[nixos/modules/services/continuous-integration/gocd-server/default.nix, line 70 [r6]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJOdmAqRQDetuYB9QD:-KNJOdmBo1cGABztWU2F:1875521456) ([raw file](https://github.com/nixos/nixpkgs/blob/ec9ff07fd5c14c99e9b0e75fc310be9c6a4f21f1/nixos/modules/services/continuous-integration/gocd-server/default.nix#L70)):_

> ``` Nix
> 
>       packages = mkOption {
>         default = [ pkgs.stdenv pkgs.jre config.programs.ssh.package pkgs.nix ];
> ```
Without adding pkgs.git to this list, you can't fetch git packages. Same for the agent.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-:-KNJP6im3KwQvyhJHlw6:54398886)_
