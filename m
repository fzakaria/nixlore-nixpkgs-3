From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: r-data.table is not compiled with OpenMP support on Darwin
Date: Fri, 19 Jan 2018 10:39:21 +0000
Message-ID: <34040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34040
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin, clang does not have OpenMP by default. So, data.table is not compiled with OpenMP support.

### Steps to reproduce
```
% nix-build -E 'with import <nixpkgs> {}; rWrapper.override { packages = [rPackages.data_table]; }'; and ./result/bin/R -q
/nix/store/nrm45kyljks3fqc85m37jby17dygc70h-R-3.4.3-wrapper
> library(data.table)
data.table 1.10.4.3
**********
This installation of data.table has not detected OpenMP support. It should still work but in single-threaded mode. If this is a Mac, please ensure you are using R>=3.4.0 and have installed the MacOS binary package from CRAN: see ?install.packages, the 'type=' argument and the 'Binary packages' section. If you compiled from source, please reinstall and precisely follow the installation instructions on the data.table homepage. This warning message should not occur on Windows or Linux. If it does and you've followed the installation instructions on the data.table homepage, please file a GitHub issue.
**********
  The fastest way to learn (by data.table authors): https://www.datacamp.com/courses/data-analysis-the-data-table-way
  Documentation: ?data.table, example(data.table) and browseVignettes("data.table")
  Release notes, videos and slides: http://r-datatable.com
```
## Technical details

- system: `"x86_64-darwin"`
- host os: `Darwin 17.4.0, macOS 10.13.3`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 1.11.16`
- channels(mnacamura): `"nixpkgs-18.03pre125635.846b5c42f19, darwin"`
- channels(root): `"nixpkgs-18.03pre118954.79cf1fca89"`
- nixpkgs: `/Users/mnacamura/Repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34040
