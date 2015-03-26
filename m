From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCE NixOS image improvements
Date: Thu, 26 Mar 2015 08:51:42 +0000
Message-ID: <6991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6991
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to get NixOS listed in Google Cloud Compute Engne, we will need to make sure we implement the following list:

Test Cases
- [x] Does the virtual machine boot successfully?
- [x] Does SSH work correctly?
- [x] Do Google tools/scripts work correctly?
- [ ] Does the virtual machine reach the “running” state within a hard cutoff time?
- [ ] Can users send/receive data from an external IP?
- [ ] Can users SSH into the virtual machine within a hard cutoff time?
- [ ] Can only authorized users SSH into the virtual machine?
- [ ] Google Daemon
  - [x] Is the Google Daemon installed?
  - [x] When an SSH key is added to the metadata, is a new user account created for the image? For each SSH key in the metadata, is there exactly one user account?
- [x] Is the image configured with the proper options?
- [x] Are the correct packages installed?
  - [x] Is the account manager job running?
  - [x] Is the address manager job running?
- [ ] Google Startup Scripts
  - [x] Are the Google Startup Scripts installed?
  - [x] Do the Google Startup Scripts work?
  - [x] Can user startup scripts be downloaded and run successfully?
- [ ] Image Bundle
  - [x] Is the Image Bundle installed?
  - [x] Does the image bundle work with basic options?
  - [x] Does the image bundle work with all options?
- [ ] Are the recommended options in the Building a Google Compute Engine Image guide set correctly?
- Note: This test case is Linux­specific.
- [ ] Python 2.6+: Is this installed?
- [x] Sshd: Is this installed?
- [ ] ISC DHCP Client: Is this installed? Is the set­hostname hook set?
- [ ] gcloud [Cloud SDK]: Is this installed? Can this run successfully?
- [ ] GSUtil: Is this installed? Can this run successfully?
- [ ] Are important packages at the correct versions?
- [x] Ssh: Is this installed?
- Note: Individual CLI tools such as gcloud/gsutil will be eventually be deprecated in favor of the unified Cloud SDK CLI tool.
- [ ] Are gcloud/gsutil at the correct version we intend to ship with the image?
- [ ] Do gcloud/gsutil version upgrades work with the image?
- [x] Is the image ​sparse​?
- Continuous Validation Process
  - [x] Is network performance acceptable?
  - [x] Is boot time acceptable?
  - [x] Is SSH time acceptable?
  - [ ] Does networking performance exceed the maximum acceptable threshold?
  - [ ] Does networking performance over time (week over week) stay acceptable?
  - [ ] Does boot time exceed the maximum acceptable threshold?
  - [ ] Does boot time stay low for X% of boots?
  - [ ] Does boot time over time (week over week) stay acceptable?
  - [ ] Do SSH connections succeed within the maximum acceptable threshold?
  - [ ] Does SSH connection time stay low for X% of SSH connections?  
  - [ ] Does SSH connection time over time (week over week) stay acceptable?

This ticket is to track the progress on this issue. @roconnor

**EDITED** by @obadz to get github friendly checkboxes. I've assumed that the filled dots were done and the translucid ones weren't but feel free to adjust as you see fit if that was wrong. The indentation was also hard to infer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6991
