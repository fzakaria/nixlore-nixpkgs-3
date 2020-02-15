From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 19.09.00 -> 19.11.00
Date: Sat, 15 Feb 2020 14:30:56 +0000
Message-ID: <74227.c586595767@nixpkgs.nixlore.dev>
In-Reply-To: <74227@nixpkgs.nixlore.dev>
References: <74227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74227#issuecomment-586595767
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes look harmless: https://wiki.ubuntu.com/FirmwareTestSuite/ReleaseNotes/19.12.00

Running the Linux program looks okay:
```
[nix-shell:~/.cache/nixpkgs-review/pr-74227]$ ./results/fwts/bin/fwts                                                                                                                                                                          
Running 114 tests, results appended to results.log                                                                                                                                                                                             
Test: Gather kernel system information.                                                                                                                                                                                                        
  Gather kernel signature.                                1 skipped, 1 info only                                                                                                                                                               
  Gather kernel system information.                       1 info only                                                                                                                                                                          
  Gather kernel boot command line.                        1 info only                                                                                                                                                                          
  Gather ACPI driver version.                             1 info only                                                                                                                                                                          
Test: Gather BIOS DMI information.                                                                                                                                                                                                             
  Gather BIOS DMI information                             1 info only                                                                                                                                                                          
Test: OPAL Processor Power Management DT Validation Tests                                                                                                                                                                                      
 Test aborted                                                                                                                                                                                                                                  
Test: OPAL Reserved memory DT Validation Test                                                                                                                                                                                                  
 Test aborted                                                                                                                                                                                                                                  
Test: OPAL Processor Recovery Diagnostics Info                                                                                                                                                                                                 
 Test aborted                                                                                                                                                                                                                                  
Test: Scan kernel log for Oopses.                                                                                                                                                                                                              
  Kernel log oops check.                                  2 passed                                                                                                                                                                             
Test: Run OLOG scan and analysis checks.                                                                                                                                                                                                       
 Test skipped.                                                                                                                                                                                                                                 
Test: Scan kernel log for errors and warnings.                                                                                                                                                                                                 
  Kernel log error check.                                 208 failed                                                                                                                                                                           
[... Many more lines ...]
```
