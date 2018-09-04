From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Tue, 04 Sep 2018 12:46:58 +0000
Message-ID: <45925.c418353619@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-418353619
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I agree. The choice in `pyslurm` is not clear to me. However, when I remove the version check, I get an error. It seems not to be compatible. Bumping the `pyslurm` version to the latest git revision, does also not work.

```
warning: pyslurm/pyslurm.pyx:59:4: 'id_t' redeclared
warning: pyslurm/pyslurm.pyx:62:10: 'PRIO_PROCESS' redeclared
warning: pyslurm/pyslurm.pyx:67:4: 'const_char_ptr' redeclared
warning: pyslurm/pyslurm.pyx:68:4: 'const_char_pptr' redeclared
warning: pyslurm/pyslurm.pyx:71:13: 'ALPS_CRAY_SYSTEM' redeclared
warning: pyslurm/slurm.pxd:15:4: 'size_t' redeclared
warning: pyslurm/slurm.pxd:241:8: 'WAIT_POWER_NOT_AVAIL' redeclared
warning: pyslurm/slurm.pxd:242:8: 'WAIT_POWER_RESERVED' redeclared
warning: pyslurm/slurm.pxd:1752:4: 'dynamic_plugin_data_t' redeclared
warning: pyslurm/slurm.pxd:1754:4: 'bitstr_t' redeclared
warning: pyslurm/slurm.pxd:2416:4: 'slurmdb_assoc_rec_t' redeclared
warning: pyslurm/slurm.pxd:2433:4: 'slurmdb_cluster_rec_t' redeclared
error: command 'gcc' failed with exit status 1
```
